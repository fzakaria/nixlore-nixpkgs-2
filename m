From: "JakeHPark" <JakeHPark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative user profile pictures
Date: Sun, 27 Sep 2026 07:52:29 +0000
Message-ID: <163080.c5853971171@nixpkgs.nixlore.dev>
In-Reply-To: <163080@nixpkgs.nixlore.dev>
References: <163080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163080#issuecomment-5853971171
X-GitHub-Login: JakeHPark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone wants a quick reusable module while someone comes up with something better, I've uploaded [Nix Home Utils](https://github.com/JakeHPark/nix-home-utils#profile-photos):

```nix
{
  nix-home-utils.profilePhotos = {
    jakehpark.source = ./jakehpark.jpg;
    another-user.source = ./another-user.jpg;
  };
}
```
