From: "tusj" <tusj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grpc fails to cross build on armv7
Date: Mon, 31 Oct 2022 19:45:45 +0000
Message-ID: <198699.c1297589157@nixpkgs.nixlore.dev>
In-Reply-To: <198699@nixpkgs.nixlore.dev>
References: <198699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198699#issuecomment-1297589157
X-GitHub-Login: tusj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@squalus I have updated the title to reflect that the failing build is on armv7. The error logs seems to indicate that there is a version incompatibility between protoc and grpc. However, I find it strange that it is only an issue for armv7.
