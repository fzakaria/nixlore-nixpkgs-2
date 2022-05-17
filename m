From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discount: 2.2.7 -> 2.2.7b
Date: Tue, 17 May 2022 06:17:09 +0000
Message-ID: <173345.c1128457159@nixpkgs.nixlore.dev>
In-Reply-To: <173345@nixpkgs.nixlore.dev>
References: <173345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173345#issuecomment-1128457159
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`calligra` failure looks unrelated and is probably an existing failure:
```
/build/calligra-3.2.1/filters/karbon/pdf/SvgOutputDev.cpp:413:36: error: cannot convert 'const std::shared_ptr<GfxFont>' to 'GfxFont*' in initialization
  413 |     GfxFont * font = state->getFont();
      |                      ~~~~~~~~~~~~~~^~
      |                                    |
      |                                    const std::shared_ptr<GfxFont>
```
