From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: manual: Attrset examples do not render correctly, showing as JSON instead
Date: Mon, 26 Oct 2020 07:25:33 +0000
Message-ID: <101525.c716361518@nixpkgs.nixlore.dev>
In-Reply-To: <101525@nixpkgs.nixlore.dev>
References: <101525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101525#issuecomment-716361518
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.literalExample` should be used to get the correct rendering.
Here's what the [manual](https://nixos.org/manual/nixpkgs/stable/) says:

### 5.1.7.9. lib.options.literalExample
For use in the `example` option attribute. It causes the given text to be included verbatim in documentation. This is necessary for example values that are not simple values, e.g., functions.
