From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensmtpd: missing makemap binary
Date: Fri, 06 Aug 2021 13:58:02 +0000
Message-ID: <100419.c894279313@nixpkgs.nixlore.dev>
In-Reply-To: <100419@nixpkgs.nixlore.dev>
References: <100419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100419#issuecomment-894279313
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/OpenSMTPD/OpenSMTPD/#setup-historical-interface it's an “historical interface,” which explains why it's not included by default.

That being said, it sounds like we could have it by just adding a symlink to the opensmtpd derivation's build. Does someone want to submit a PR adding it?
