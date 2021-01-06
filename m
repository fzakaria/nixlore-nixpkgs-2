From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slimserver >= 7.9.2 fails to install plugins due to a missing dependency (Net::HTTPS::NB)
Date: Wed, 06 Jan 2021 21:48:34 +0000
Message-ID: <108617.c755734299@nixpkgs.nixlore.dev>
In-Reply-To: <108617@nixpkgs.nixlore.dev>
References: <108617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108617#issuecomment-755734299
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an addendum: `slimserver` still seems to be able to limp along more or less without the library embedded (as the message above indicates, it just seems to try using unencrypted HTTP). 

While this is fine for e.g. internet radio, it seems to break the plugin downloader as well as the Spotify plugin, though.
