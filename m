From: "pniedzwiedzinski" <pniedzwiedzinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brave Browser Extensions
Date: Fri, 02 Oct 2020 09:12:17 +0000
Message-ID: <96687.c702617675@nixpkgs.nixlore.dev>
In-Reply-To: <96687@nixpkgs.nixlore.dev>
References: <96687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96687#issuecomment-702617675
X-GitHub-Login: pniedzwiedzinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what I found after a bit of research.

There're a couple of ways to install extension manually:

### `/usr/share/chromium/extensions`

```json
// /usr/share/chromium/extensions/pjmbgaakjkbhpopmakjoedenlfdmcdgm.json
{
    "external_crx": "/usr/lib/browserpass-chromium/browserpass-chromium-3.1.1.crx",
    "external_version": "3.1.1"
}
```

But this won't work now: https://github.com/brave/brave-browser/issues/5761

### `.config/BraveSoftware/Brave-Browser/Default/Extensions`

Here lives the source of every extension, but I'm not sure if just putting a new extension here will enable it. TODO
