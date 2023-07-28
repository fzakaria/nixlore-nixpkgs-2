From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fcitx5: add quickPhrase
Date: Fri, 28 Jul 2023 15:37:20 +0000
Message-ID: <245886.c1655899032@nixpkgs.nixlore.dev>
In-Reply-To: <245886@nixpkgs.nixlore.dev>
References: <245886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245886#issuecomment-1655899032
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is pretty cool! But do you mind if we make the API into an attrset?

Something like this:

```
quickPhrases = {
  smile = "（・∀・）";
  angry = "(￣ー￣)";
}
