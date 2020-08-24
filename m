From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassx-community: Text and images are cut-off
Date: Mon, 24 Aug 2020 10:59:02 +0000
Message-ID: <95749.c679059152@nixpkgs.nixlore.dev>
In-Reply-To: <95749@nixpkgs.nixlore.dev>
References: <95749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95749#issuecomment-679059152
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So apparently it does have something to do with scaling. (However still not using any display scaling as far as i know)

Setting `QT_SCALE_FACTOR_ROUNDING_POLICY=Round` as seen in https://github.com/keepassxreboot/keepassxc/issues/5015#issuecomment-658133457 fixes my issue.

```bash
QT_SCALE_FACTOR_ROUNDING_POLICY=Round keepassxc
```
![2020-08-24-125728_958x568_scrot](https://user-images.githubusercontent.com/6740669/91037553-7c233e00-e609-11ea-8b7b-8152f4f2e1f5.png)
