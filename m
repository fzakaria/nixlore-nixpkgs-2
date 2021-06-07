From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pleroma: init at 2.3.50
Date: Mon, 07 Jun 2021 12:36:09 +0000
Message-ID: <125934.c855887835@nixpkgs.nixlore.dev>
In-Reply-To: <125934@nixpkgs.nixlore.dev>
References: <125934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125934#issuecomment-855887835
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have implemented all the suggested changes :slightly_smiling_face: 
The new mix2nix correctly identified `jose`, but incorrectly identified `base64url` :see_no_evil: 
The closure size was greatly reduced from ~900M to ~270M.
