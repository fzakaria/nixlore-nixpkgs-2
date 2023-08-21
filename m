From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Quarto 1.3
Date: Mon, 21 Aug 2023 06:49:58 +0000
Message-ID: <232090.c1685750128@nixpkgs.nixlore.dev>
In-Reply-To: <232090@nixpkgs.nixlore.dev>
References: <232090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232090#issuecomment-1685750128
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it might be best if we simply provide an unwrapped version of the Quarto build

I do agree that it would make sense, and would be in line with other packages.

In the meantime, since Pandoc was upgraded, would you be willing to modify your PR so that it contains just the update, and use `dart-sass` like #237814? I tested this locally and it should work.

You can run `quarto check` on your end, it should report if either pandoc is not the required version (`Could not find data file templates/styles.citations.html`), or if the sass compiler is not the right one (`Invalid Version: 1.65.1 compiled with dart2js 3.0.7`).

The r-ryantm bot is also telling me that quarto 1.3.450 was released.
