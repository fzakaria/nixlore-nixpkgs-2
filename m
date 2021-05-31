From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: add patch for CVE-2021-32613
Date: Mon, 31 May 2021 12:16:09 +0000
Message-ID: <125066.c851450642@nixpkgs.nixlore.dev>
In-Reply-To: <125066@nixpkgs.nixlore.dev>
References: <125066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125066#issuecomment-851450642
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes it's a bit random which issues get picked up and have a CVE created for them, but I'd consider this issue as much a security issue as the existing patch, and the patch is demonstrably benign ("don't free this if it points to the address I'm just about to pass to `copy_object()` and then return")
