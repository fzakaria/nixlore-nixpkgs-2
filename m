From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] php: Multiple package and extension updates
Date: Sat, 26 Jun 2021 10:13:16 +0000
Message-ID: <128087.c868980035@nixpkgs.nixlore.dev>
In-Reply-To: <128087@nixpkgs.nixlore.dev>
References: <128087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128087#issuecomment-868980035
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know why they consider it a major version bump after reading that because all I could find was big fixes and things that could fit in a minor versions bump.

There are some BC breaks in rule names and values, see the [upgrade guide](https://github.com/FriendsOfPHP/PHP-CS-Fixer/blob/v3.0.0/UPGRADE-v3.md). Also minimal PHP version has changed.
