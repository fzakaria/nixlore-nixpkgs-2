From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: remove `runVend`
Date: Sat, 02 Jul 2022 03:45:00 +0000
Message-ID: <176831.c1172826521@nixpkgs.nixlore.dev>
In-Reply-To: <176831@nixpkgs.nixlore.dev>
References: <176831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176831#issuecomment-1172826521
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact that `runVend` was removed completely without any warnings gave me a lot of headaches with an out-of-tree go package I maintain, after updating nixpkgs to the version past this commit. Would you consider adding back the argument and assert?
