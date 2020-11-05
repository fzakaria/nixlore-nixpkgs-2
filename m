From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] openjdk: 11.0.8 -> 11.0.9
Date: Thu, 05 Nov 2020 13:00:39 +0000
Message-ID: <102831.c722363039@nixpkgs.nixlore.dev>
In-Reply-To: <102831@nixpkgs.nixlore.dev>
References: <102831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102831#issuecomment-722363039
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kisik21 I guess normally you'd adjust `java.security` file. I think in NixOs there's currently no way todo adjustments to that file via configuration. So the only way for an end user would be to pass a system argument `java.security.properties` to set an own `java.security` file.
