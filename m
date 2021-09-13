From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop Wayland window doesn't show anymore
Date: Mon, 13 Sep 2021 12:32:49 +0000
Message-ID: <137377.c918145353@nixpkgs.nixlore.dev>
In-Reply-To: <137377@nixpkgs.nixlore.dev>
References: <137377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137377#issuecomment-918145353
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it seems as if the patch (https://github.com/vector-im/element-desktop/commit/96e5389779f60c91b8fe80d7bd9af413d72ec61f) isn't part of 1.8.4: https://github.com/vector-im/element-desktop/compare/v1.8.2...v1.8.4

I think it's more important currently to get the element changes out to fix their security issue, but after that I'd just try to apply the patch to get this fixed :)
