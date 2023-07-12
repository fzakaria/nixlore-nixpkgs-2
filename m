From: "SimonBrandner" <SimonBrandner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Viber 18.2.0.2
Date: Wed, 12 Jul 2023 07:54:31 +0000
Message-ID: <193394.c1632025794@nixpkgs.nixlore.dev>
In-Reply-To: <193394@nixpkgs.nixlore.dev>
References: <193394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193394#issuecomment-1632025794
X-GitHub-Login: SimonBrandner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just had a go at updating the package though when actually running it I get

```shell
(viber:354492): GStreamer-CRITICAL **: 09:52:43.560: gst_element_link_many: assertion 'GST_IS_ELEMENT (element_2)' failed
zsh: segmentation fault (core dumped)  ./result/bin/viber
```

and I am not really sure how to resolve that. Internet seems to suggest the issue is in the app though it seems to work fine on Debian
