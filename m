From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-stage-control: only regen node deps when version changes
Date: Sun, 30 Oct 2022 16:51:53 +0000
Message-ID: <197708.r1161163697@nixpkgs.nixlore.dev>
In-Reply-To: <197708@nixpkgs.nixlore.dev>
References: <197708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197708#pullrequestreview-1161163697
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't need to rely on the string length and can just check if the variable is set
