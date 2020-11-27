From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wxPython_4_0: build on darwin
Date: Fri, 27 Nov 2020 21:34:34 +0000
Message-ID: <105159.c734994498@nixpkgs.nixlore.dev>
In-Reply-To: <105159@nixpkgs.nixlore.dev>
References: <105159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105159#issuecomment-734994498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fricklerhandwerk Well, I could not get it to work.

```
../../../sip/cpp/sip_webkitwxWebKitCtrl.cpp:50:35: error: unknown class name 'wxWebKitCtrl'; did you mean 'sipwxWebKitCtrl'?
class sipwxWebKitCtrl : public  ::wxWebKitCtrl
```
and 20 more of such errors.

I tried differnet versions and compile flags and fetching from GitHub but everything failed with similar errors but at different positions.

@LnL7 Do you have any idea?
