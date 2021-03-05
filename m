From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [needs new maintainer] python3Packages.google_api_python_client: 1.12.8 -> 2.0.2
Date: Fri, 05 Mar 2021 14:51:33 +0000
Message-ID: <115194.c791467467@nixpkgs.nixlore.dev>
In-Reply-To: <115194@nixpkgs.nixlore.dev>
References: <115194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115194#issuecomment-791467467
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115194` at cc4be816 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  30 packages built:

- beancount <https://gist.github.com/c19c8888b29942dff1549b857ef8aab5> (python38Packages.beancount)
- deja-dup <https://gist.github.com/3d6d2a46b8e49fa5b477ba5e7c76a34b>
- duplicity <https://gist.github.com/e25008930a08a3cf1b5d789bf27a944b>
- duply <https://gist.github.com/c330095754235083ba396d7854dc4dfb>
- fava <https://gist.github.com/ec46d3d1c68dcb6b1652d55980c423ea>
- gcalcli <https://gist.github.com/0c19b5bc473d434aad643454b8ecf15d>
- kmymoney <https://gist.github.com/94500ca818b6b0aea9dc51adab22e189>
- ledger2beancount <https://gist.github.com/ca26394b5fc2b2d2f9c30553bb39cbbc>
- lieer <https://gist.github.com/87db2ee104250500f386cf0597e5e30f>
- python37Packages.beancount <https://gist.github.com/2778df0ea3154d529890ae6c9a30d269>
- python37Packages.beancount_docverif <https://gist.github.com/685e6ced0a22985c49173db63a6dedba>
- python37Packages.goobook <https://gist.github.com/6c77923460d85bcd513ae74526de7e31>
- python37Packages.google_api_python_client <https://gist.github.com/8aa6557efe7991827bd1e1ce42e98403>
- python37Packages.oauthenticator <https://gist.github.com/6ca9c1d0e56933209c4ea0a003b22e51>
- python37Packages.pydrive <https://gist.github.com/efbce0fa5332674bc6ec770c95c3f3ff>
- python37Packages.weboob <https://gist.github.com/8c7736bc334cf2c2e059dd050818e6cf>
- python38Packages.beancount_docverif <https://gist.github.com/ccddd55b9c2bedb8905c22670723f8a6>
- python38Packages.goobook <https://gist.github.com/572618ca1b37c033258ca1efb5bff8dc>
- python38Packages.google_api_python_client <https://gist.github.com/4636375d58e9106d2ea88d576f15baf4>
- python38Packages.oauthenticator <https://gist.github.com/97ff84f937671af28b9bc6bdbd8f3599>
- python38Packages.pydrive <https://gist.github.com/03d921eb97ead73a7c9dd3316d4ebff4>
- python38Packages.weboob <https://gist.github.com/e25838fdd62c97508b4c16a9476de0e5>
- python39Packages.beancount <https://gist.github.com/2cb1286139c9bb8c5493e738ca72dc03>
- python39Packages.beancount_docverif <https://gist.github.com/cc2e7e0ecf9346a3be81210a94a9f2e7>
- python39Packages.goobook <https://gist.github.com/50c4e9d9ac09bc37404727190a7bdc70>
- python39Packages.google_api_python_client <https://gist.github.com/21d2ebc5e14694bf3bdae4184608a49d>
- python39Packages.oauthenticator <https://gist.github.com/29e799ef9ad7e65d8b19ef793a8adf1a>
- python39Packages.pydrive <https://gist.github.com/c306e91cc02efc0202a92f5aa31bb4a8>
- python39Packages.weboob <https://gist.github.com/983e5b01fd5550c02765aa336ae5c277>
- tuijam <https://gist.github.com/00dd0f1c86bbc7d3530f1a2544fbebc7>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/google-api-python-client/default.nix:37:5:
```
   |
37 |     maintainers = with maintainers; [ ];
   |     ^
```
--------

Result of `nixpkgs-review pr 115194` at cc4be816 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  30 packages built:

- beancount <https://gist.github.com/12f588a2590b960e46645802eafee891> (python38Packages.beancount)
- deja-dup <https://gist.github.com/ddd84ed6a69b2867a05b2a49a5c524a6>
- duplicity <https://gist.github.com/26094ef0742b608bf3e1f8bbb393c158>
- duply <https://gist.github.com/8cadf0d50d5b7a5075df57dada2b4e9f>
- fava <https://gist.github.com/e44d0f1c9a4615bf57dd769f9fd5bcb5>
- gcalcli <https://gist.github.com/b017bd1e99382f6e1bee7d296b5c2586>
- kmymoney <https://gist.github.com/a6dc722530287ad9ba248f465b92b8e3>
- ledger2beancount <https://gist.github.com/11e5b2010e65e09715a130b5bc7ee423>
- lieer <https://gist.github.com/4ecd8b76ac46724523680c17652d2300>
- python37Packages.beancount <https://gist.github.com/6293d5e4b7615f5f87d4ef70b38548bd>
- python37Packages.beancount_docverif <https://gist.github.com/282f4cf13296b7a5846df48afb2b88a8>
- python37Packages.goobook <https://gist.github.com/c31d69980c1974b23d12dd735e2411b0>
- python37Packages.google_api_python_client <https://gist.github.com/1cd933d531363e650e03069edbc1d378>
- python37Packages.oauthenticator <https://gist.github.com/c93913d4954cf0b20a0c5a7271d07d86>
- python37Packages.pydrive <https://gist.github.com/5b8b2063b6860a5e405c0f8d2577aa60>
- python37Packages.weboob <https://gist.github.com/65a75f6d4b985a5c116afb2a802b6825>
- python38Packages.beancount_docverif <https://gist.github.com/d5128f396765d54ef939336a7680b57c>
- python38Packages.goobook <https://gist.github.com/b26db200838e3a103ac76eef2850dabd>
- python38Packages.google_api_python_client <https://gist.github.com/c26940ed66bd95177992731d47473cee>
- python38Packages.oauthenticator <https://gist.github.com/17ede69e9968f3fa0be8ff0f825006f1>
- python38Packages.pydrive <https://gist.github.com/b789bd96cd5c04d742f7f6b7c2803766>
- python38Packages.weboob <https://gist.github.com/be65332e3e03969751797b96d1c5f15e>
- python39Packages.beancount <https://gist.github.com/7df2ef6972af0a4f2080b04cf8252581>
- python39Packages.beancount_docverif <https://gist.github.com/7eeee5bfd7cb4a52c38bb5c06d57e903>
- python39Packages.goobook <https://gist.github.com/81e8dcd60e4b55055f7451e29538b096>
- python39Packages.google_api_python_client <https://gist.github.com/2fe98b1e2d52e757ebec6a01718bf0a5>
- python39Packages.oauthenticator <https://gist.github.com/acafc09819b492e09614a97e74525b23>
- python39Packages.pydrive <https://gist.github.com/1af353730d03f770a6c6044a3db8842c>
- python39Packages.weboob <https://gist.github.com/e7d4823ac997d9a6c5cae2ff5b3e9650>
- tuijam <https://gist.github.com/20743208d24c8fb09ef27a21e423c60a>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/google-api-python-client/default.nix:37:5:
```
   |
37 |     maintainers = with maintainers; [ ];
   |     ^
```
