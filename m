From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] installer: split sd cards -> base for bespoke sd images
Date: Sun, 21 Feb 2021 17:34:39 +0000
Message-ID: <110827.r594863220@nixpkgs.nixlore.dev>
In-Reply-To: <110827@nixpkgs.nixlore.dev>
References: <110827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110827#pullrequestreview-594863220
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

To summarize, this moves modules around so that their file paths actually make sense and extracts parts of them into new files so that they can be used independently, all without modifying existing installer image configurations.

Reviewed-by: roberth <roberth@users.noreply.github.com>
