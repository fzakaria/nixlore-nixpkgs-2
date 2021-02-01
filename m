From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpa_supplicant: backport support for OWE
Date: Mon, 01 Feb 2021 08:33:53 +0000
Message-ID: <111498.r580111111@nixpkgs.nixlore.dev>
In-Reply-To: <111498@nixpkgs.nixlore.dev>
References: <111498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111498#pullrequestreview-580111111
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Note wrt. last message.

The OWE support seems to already be implemented in 2.9. This patch "only" advertises the OWE key support to the DBUS interface.

The patch has been applied upstream: https://www.spinics.net/lists/hostap/msg06661.html, LGTM.

Reviewed-by: picnoir <picnoir@users.noreply.github.com>
