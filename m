From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix some src hashes found while reviewing #220237
Date: Mon, 13 Mar 2023 21:34:01 +0000
Message-ID: <221014.c1466994774@nixpkgs.nixlore.dev>
In-Reply-To: <221014@nixpkgs.nixlore.dev>
References: <221014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221014#issuecomment-1466994774
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I just noticed that the python 3.11 variant should be disabled. It's not supported (https://github.com/microsoft/debugpy) and fails to build.
