From: "jfchevrette" <jfchevrette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error installing package - attribute 'jless' in selection path 'nixos.jless' not found
Date: Thu, 03 Mar 2022 13:12:06 +0000
Message-ID: <162489.c1058027978@nixpkgs.nixlore.dev>
In-Reply-To: <162489@nixpkgs.nixlore.dev>
References: <162489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162489#issuecomment-1058027978
X-GitHub-Login: jfchevrette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 - channels(root): `"nixos-21.11.336020.2128d0aa28e"`
 ```
Your channel seem to be up-to-date as of Feb 16, 2022 at commit https://github.com/NixOS/nixpkgs/commit/2128d0a

jless was backported to 21.11 on Feb 17 in commit https://github.com/NixOS/nixpkgs/commit/b68340cbd4165c48c1cdf025009018dc0de7ee7f

Update and jless should become available to install
