From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frei0r: 1.7.0 -> 1.8.0, and fix/add cudaSupport
Date: Mon, 08 May 2023 22:33:27 +0000
Message-ID: <226666.c1539149888@nixpkgs.nixlore.dev>
In-Reply-To: <226666@nixpkgs.nixlore.dev>
References: <226666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226666#issuecomment-1539149888
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of nixpkgs-review pr 226666 --extra-nixpkgs-config '{ cudaCapabilities = [ "8.6" ]; }' 

Darn, I forgot `cudaSupport = true`.
It builds and looks reasonable, but I didn't test the runtime
