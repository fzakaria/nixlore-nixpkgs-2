From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpa_supplicant: backport support for OWE
Date: Mon, 01 Feb 2021 08:36:50 +0000
Message-ID: <111498.c770676598@nixpkgs.nixlore.dev>
In-Reply-To: <111498@nixpkgs.nixlore.dev>
References: <111498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111498#issuecomment-770676598
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the giggles: 

```C
	/*
	 * KeyMgmt
	 *
	 * When adding a new entry here, please take care to extend key_mgmt[]
	 * and keep documentation in doc/dbus.doxygen up to date.
	 */
```

Of course, the doc hasn't been updated here.
