From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] fcitx5: 5.0.19 -> 5.0.20 and its plugins.
Date: Wed, 23 Nov 2022 02:19:57 +0000
Message-ID: <202037.c1324465013@nixpkgs.nixlore.dev>
In-Reply-To: <202037@nixpkgs.nixlore.dev>
References: <202037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202037#issuecomment-1324465013
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest I also don't know much about it, I guess to test this you can use the keyboard module, since I have no idea whether standalone emoji support is added elsewhere, e.g. maybe there is [such support](https://github.com/fcitx/fcitx5-chinese-addons/blob/5.0.16/im/pinyin/emoji.txt) in fcitx5-chinese-addons, I don't know:

**1** Make sure you have enabled the emoji module (it is [translated](https://github.com/fcitx/fcitx5/blob/5.0.20/po/zh_CN.po#L674) as 颜文字 in zh_CN) in the addons list. Restart fcitx after you enable / disable some modules.

![](https://user-images.githubusercontent.com/20080233/203454675-f9667e33-5a1a-4979-943e-455c4e2785bd.png)

... and make sure you have American English keyboard added as an input method

![](https://user-images.githubusercontent.com/20080233/203454737-af24aeed-bd1c-40e3-bef9-fab0da2cb822.png)

... and make sure you have emoji enabled in the keyboard module settings

![](https://user-images.githubusercontent.com/20080233/203455379-d6ccc3e6-6b65-4fe3-9c4d-e3b8dd773f26.png)

**2** Now use the American English keyboard, enable completion with Ctrl + Alt + H (or something according to your settings).

![](https://user-images.githubusercontent.com/20080233/203456232-3fd3ca22-c0a7-479c-9f76-cd62619d7652.png)

... and type `smile`. You should see an emoji in the candidate list

![](https://user-images.githubusercontent.com/20080233/203456431-099293ba-ac14-467f-9ddb-89d24c40d9fb.png)
