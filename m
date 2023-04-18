From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsapp-emoji-linux: init at 2.22.8.79-1
Date: Tue, 18 Apr 2023 12:13:36 +0000
Message-ID: <226690.c1512989918@nixpkgs.nixlore.dev>
In-Reply-To: <226690@nixpkgs.nixlore.dev>
References: <226690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226690#issuecomment-1512989918
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's working!!

It appears as "Apple Color Emoji"

To test in NixOS you just build the package with nixpkgs-review for example then add the output path to `fonts.fonts`, for example:

```nix
{ }:
{
  fonts.fonts = [ "/nix/store/v8jxb2lbcmch96zg7lhf6h4smxwa3l4m-whatsapp-emoji-linux-2.22.8.79-1" ];
}
```
![Captura de tela_2023-04-18_09-15-08](https://user-images.githubusercontent.com/15693688/232774167-9fe5171b-200c-402a-bfe7-85b8c0a1e945.png)
