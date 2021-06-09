From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: Auto-update: 26 new, 70 changed.
Date: Wed, 09 Jun 2021 23:37:48 +0000
Message-ID: <126412.c858169548@nixpkgs.nixlore.dev>
In-Reply-To: <126412@nixpkgs.nixlore.dev>
References: <126412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126412#issuecomment-858169548
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Great, thank you! I'm actually really happy about how easy it is to review these. The convention with suffixing the name of the author is a good idea in general, but the extension that we had in first should not be renamed due to backwards compatibility.

Ok.  Fixed.

It feels crummy picking one of the _five_ hide-activities-button extensions to get the unqualified `hide-activities-button` name.  It feels like picking a 'winner' in some sense — the power of defaults is very strong.  I haven't vetted any of these extensions or their authors.  But you're right about backwards compatibility; breaking existing configs is also bad.  Turning unqualified names into aliases that emit deprecation warnings when a challenger appears feels like more trouble & churn than it's worth. While slightly arbitrary, I guess "first extension to support gnome-shell 38 or 40 wins the unqualified name" is a good-enough naming policy.  :)
