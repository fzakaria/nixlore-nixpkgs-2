From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lldb: fix python lldb library
Date: Mon, 07 Jun 2021 22:38:28 +0000
Message-ID: <126091.c856307976@nixpkgs.nixlore.dev>
In-Reply-To: <126091@nixpkgs.nixlore.dev>
References: <126091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126091#issuecomment-856307976
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I wonder if the thing to do would be to wrap the `lldb` executable (pre)fixing the correct `PYTHONPATH`, so a user doesn't have to fully inject the package into their environment to be able to use it properly.
