From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkcord4: init at 0.0.6
Date: Wed, 30 Nov 2022 11:43:47 +0000
Message-ID: <200179.r1199174334@nixpkgs.nixlore.dev>
In-Reply-To: <200179@nixpkgs.nixlore.dev>
References: <200179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200179#pullrequestreview-1199174334
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works. The login token can be extracted from the regular Discord desktop application's local storage database:

```
grep -aoP '[\w-]{24}\.[\w-]{6}\.[\w-]*' ~/.config/discord/Local\ Storage/leveldb/*.ldb
```

![Screenshot from 2022-11-30 11-25-44](https://user-images.githubusercontent.com/1903556/204787585-f6e7b9a6-fbdb-49d1-bb69-3e0a20322a55.png)

Reviewed-by: hmenke <hmenke@users.noreply.github.com>
