From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlrctl: init at 0.2.1
Date: Thu, 10 Jun 2021 09:23:10 +0000
Message-ID: <125579.c858462324@nixpkgs.nixlore.dev>
In-Reply-To: <125579@nixpkgs.nixlore.dev>
References: <125579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125579#issuecomment-858462324
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, this should not be marked no-error. The warnings are there for a reason! This is now masking a logic bug on AArch64. The correct fix is probably to cast to unsigned char & check if the value is > 127.
