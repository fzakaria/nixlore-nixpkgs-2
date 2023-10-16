From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifi7: 7.4.156 -> 7.5.176
Date: Mon, 16 Oct 2023 11:40:54 +0000
Message-ID: <257104.c1764287153@nixpkgs.nixlore.dev>
In-Reply-To: <257104@nixpkgs.nixlore.dev>
References: <257104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257104#issuecomment-1764287153
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pinpox What version and config are you using? 
If the JDK/JRE is 16+, `add-opens` should exist.

Besides, you shouldn't use JDK/JRE 16+ with Unifi Controllers below 7.5. It breaks.
