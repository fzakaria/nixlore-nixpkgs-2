From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asterisk: add sub-package with ldap support
Date: Sun, 26 Mar 2023 17:00:34 +0000
Message-ID: <220892.c1484158041@nixpkgs.nixlore.dev>
In-Reply-To: <220892@nixpkgs.nixlore.dev>
References: <220892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220892#issuecomment-1484158041
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just tested this; it builds, and the res_config_ldap.so module shows up in `asterisk -x "module show"`. Not tested: actually using the module for anything (didn't feel like deploying an ldap for that :see_no_evil: ).
