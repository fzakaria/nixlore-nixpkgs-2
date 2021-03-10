From: "jollheef" <jollheef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: place config.h to the right place
Date: Wed, 10 Mar 2021 10:26:36 +0000
Message-ID: <115538.c795210817@nixpkgs.nixlore.dev>
In-Reply-To: <115538@nixpkgs.nixlore.dev>
References: <115538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115538#issuecomment-795210817
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what project if I may inquire ?

Well, the project is [panda](https://github.com/panda-re/panda), but the plugin that requires it doesn't builds with the latest Wireshark, and old Wireshark doesn't build with the current dependencies, so I would disable it anyway. So it will not be helpful to use it for a check.
