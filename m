From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution-ews: Crashes in GNOME
Date: Fri, 08 Oct 2021 11:22:29 +0000
Message-ID: <140853.c938562982@nixpkgs.nixlore.dev>
In-Reply-To: <140853@nixpkgs.nixlore.dev>
References: <140853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140853#issuecomment-938562982
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hmenke: Do you have the message `Settings schema 'org.gnome.evolution.calendar' is not installed` in the logs?

**edit**
I re-ran tests without `evolution-ews` and without previously having set up an `ews` account which works fine, also without schema warning. So this problem seems limited to `evolution` with `evolution-ews`. Description and title was updated accordingly.
