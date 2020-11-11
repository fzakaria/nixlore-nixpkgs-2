From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add api version for automation tools
Date: Wed, 11 Nov 2020 08:47:05 +0000
Message-ID: <103401.c725289976@nixpkgs.nixlore.dev>
In-Reply-To: <103401@nixpkgs.nixlore.dev>
References: <103401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103401#issuecomment-725289976
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildPython*` nowadays consists of many hooks. We've made some changes to those regularly, which impacts the builds, but not so much the interface (removing a hook simply means an option is not being used). The question is where to draw the line to increase the version number.

With the upcoming breaking change it is obvious, the main parameters of the function change. But with e.g. https://github.com/NixOS/nixpkgs/pull/102949 `makeWrapperArgs` will probably be renamed. Should we then also increase the version?

A question I guess to ask is  "what parts need to be acted upon if they change?".
