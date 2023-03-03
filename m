From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers.writeNginxConfig: use crossplane to test the output
Date: Fri, 03 Mar 2023 06:24:27 +0000
Message-ID: <219247.c1453041346@nixpkgs.nixlore.dev>
In-Reply-To: <219247@nixpkgs.nixlore.dev>
References: <219247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219247#issuecomment-1453041346
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/5zjmqwpgc047byc9zmpvrkgi960clhm6-nginx.conf.drv' failed with exit code 5;
       last 10 log lines:
       >
       > ==================== Summary ===================
       > Total issues:
       >     Unspecified: 0
       >     Low: 0
       >     Medium: 0
       >     High: 0
       >
       > invalid number of arguments in "proxy_pass" directive in /nix/store/h007vhip0yxyp05mh34grsakz6y8dd2m-nginx.conf:44
       > "server" directive is not allowed here in /nix/store/h007vhip0yxyp05mh34grsakz6y8dd2m-nginx.conf:47
``` when I try to run the nginx test.
