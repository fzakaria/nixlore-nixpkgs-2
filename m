From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack: Screensharing broken (4.33.84/4.33.90)
Date: Sat, 23 Sep 2023 13:58:21 +0000
Message-ID: <254522.c1732324635@nixpkgs.nixlore.dev>
In-Reply-To: <254522@nixpkgs.nixlore.dev>
References: <254522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254522#issuecomment-1732324635
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SebTM do you mean `Help -> About Slack` ? this also works for me

Correct, I can see the following in logs:

```
[09/23/23, 15:56:57:752] info: Store: CREATE_WINDOW {
  "type": "about-box"
}
[09/23/23, 15:56:57:752] info: Store: CREATE_WINDOW {
  "type": "about-box"
}
[09/23/23, 15:56:59:191] info: Store: CREATE_WINDOW {
  "type": "about-box"
}
[09/23/23, 15:56:59:191] info: Store: CREATE_WINDOW {
  "type": "about-box"
}
```

Tried multiple times to open it and can see this events but main windows is not blocked (still usable) and no new window can be found.
