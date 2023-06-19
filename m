From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Mon, 19 Jun 2023 07:25:02 +0000
Message-ID: <238331.c1596651693@nixpkgs.nixlore.dev>
In-Reply-To: <238331@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#issuecomment-1596651693
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs already relies on broken function equality. This PR makes it rely on it less; the replaced functions are there only as backwards-compatibility warnings and can presumably be dropped in the future.
