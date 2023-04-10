From: "rafaelsgirao" <rafaelsgirao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: handle invalid json in disable-breaking-updates
Date: Mon, 10 Apr 2023 19:12:07 +0000
Message-ID: <225357.c1502199298@nixpkgs.nixlore.dev>
In-Reply-To: <225357@nixpkgs.nixlore.dev>
References: <225357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225357#issuecomment-1502199298
X-GitHub-Login: rafaelsgirao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know I'm late to the party since this has already been merged, but when/if Discord gets a breaking update and the settings file is invalid for whatever reason, won't this get the user stuck in Discord's breaking update screen? I don't think it's good to let the user get stuck there without any additional info: it sort of defeats the purpose of the script in the first place.
