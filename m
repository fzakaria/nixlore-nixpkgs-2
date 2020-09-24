From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: disable by default
Date: Thu, 24 Sep 2020 21:14:48 +0000
Message-ID: <98629.r495956151@nixpkgs.nixlore.dev>
In-Reply-To: <98629@nixpkgs.nixlore.dev>
References: <98629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98629#pullrequestreview-495956151
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is hard to tell how common are servers that do not do image processing and if libraries like imagemagick can work without fontconfig when the image manipulation does not use texts (e.g. generating thumbnails for a gallery, cropping avatars in web app).
