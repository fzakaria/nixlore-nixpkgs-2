From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trealla: init at 1.7.65
Date: Mon, 08 Mar 2021 08:31:08 +0000
Message-ID: <115380.c792575179@nixpkgs.nixlore.dev>
In-Reply-To: <115380@nixpkgs.nixlore.dev>
References: <115380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115380#issuecomment-792575179
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't we love floating point errors? 😆 Will open an issue upstream.
```ShellSession
trealla> 2c2
trealla> < [[3.0000000000000036,2.0000000000000009],[5.0000000000000053,0.99999999999999267],[-5.773159728050814e-15,1.0000000000000027],[0.99999999999999623,1.0000000000000036]]
trealla> ---
trealla> > [[3.0000000000000027,2.0000000000000009],[5.0000000000000036,0.99999999999999389],[-4.4408920985006262e-15,1.0000000000000024],[0.99999999999999756,1.0000000000000031]]
trealla> Running tests/issues/test082.pl ...
trealla> Running tests/issues/test088.pl ...
trealla> Running tests/issues/test091.pl ...
trealla> Running tests/issues/test093.pl ...
trealla> Running tests/issues/test094.pl ...
trealla> Running tests/issues/test108.pl ...
trealla> Running tests/issues/test116.pl ...
trealla> Running tests/issues/test132.pl ...
trealla> ============
trealla> TEST SUMMARY
trealla> ============
trealla> Failed: 1
trealla> Succeeded: 125
trealla> installing
```
