From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckstation: init at unstable-2020-12-28
Date: Tue, 29 Dec 2020 13:33:09 +0000
Message-ID: <107878.c752076108@nixpkgs.nixlore.dev>
In-Reply-To: <107878@nixpkgs.nixlore.dev>
References: <107878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107878#issuecomment-752076108
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You might consider opening an issue upstream to replace `gtk2` because it isn't supported anymore.

It seems the UI is written in Qt, they use GTK2 only for the native file-selector dialog. 🤷

We might be able to patch that out and use Qt file-selector dialog instead, but I am unsure this will be accepted by upstream.
However, I don't think this should be a blocker of letting this PR in ATM.
