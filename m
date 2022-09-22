From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stylua: 0.14.3 -> 0.15.0
Date: Thu, 22 Sep 2022 00:34:54 +0000
Message-ID: <192279.c1254366642@nixpkgs.nixlore.dev>
In-Reply-To: <192279@nixpkgs.nixlore.dev>
References: <192279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192279#issuecomment-1254366642
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the lua54 feature implies lua53, and the same for lua52
I don't think something like `allFeatures ? true` fits here
