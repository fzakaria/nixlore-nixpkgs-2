From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: console.earlySetup does not build
Date: Mon, 01 Mar 2021 09:30:07 +0000
Message-ID: <114698.c787802725@nixpkgs.nixlore.dev>
In-Reply-To: <114698@nixpkgs.nixlore.dev>
References: <114698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114698#issuecomment-787802725
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@collares: Yeah, I think you're not supposed to put the suffix in the font name. 
```
   console.font
           The font used for the virtual
           consoles. Leave empty to use
           whatever the setfont program
           considers the default font.

           Type: string

           Default: "Lat2-Terminus16"

           Example: "LatArCyrHeb-16"

```
