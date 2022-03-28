From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-unwrapped: fix drmSupport option
Date: Mon, 28 Mar 2022 06:39:58 +0000
Message-ID: <109133.c1080258747@nixpkgs.nixlore.dev>
In-Reply-To: <109133@nixpkgs.nixlore.dev>
References: <109133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109133#issuecomment-1080258747
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes. Setting
> 
> ```
>   pref("media.gmp-widevinecdm.visible", true);
>   pref("media.gmp-widevinecdm.enabled", true);
> ```
> 
> via `about:config`.

The question is, how trivial would it be for an average user to come up with that - what kind of web search will they perform and how likely they long will it take them to find the issue. I did a quick search of "firefox no drm" and I haven't found a website mentioning these config options, hence I downvote :-1: the change in it's current form.

Taking the change here as a start, I think we also need to enable `drmSupport` by default, with a proper comment explaining that one can disable the download of the blobs with a proper change in `about:config`.
