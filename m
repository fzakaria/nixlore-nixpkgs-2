From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add package wmderland
Date: Thu, 29 Oct 2020 23:58:57 +0000
Message-ID: <101852.c719090104@nixpkgs.nixlore.dev>
In-Reply-To: <101852@nixpkgs.nixlore.dev>
References: <101852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101852#issuecomment-719090104
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, `src/utils.cc` needs to have its call to `notify-send` replaced with `${libnotify}/bin/notify-send`
See https://github.com/aesophor/wmderland/blob/a40a3505dd735b401d937203ab6d8d1978307d72/src/util.cc#L265-L267
