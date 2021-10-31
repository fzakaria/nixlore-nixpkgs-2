From: "billewanick" <billewanick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update lemmy UI
Date: Sun, 31 Oct 2021 21:45:15 +0000
Message-ID: <143611.c955796940@nixpkgs.nixlore.dev>
In-Reply-To: <143611@nixpkgs.nixlore.dev>
References: <143611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143611#issuecomment-955796940
X-GitHub-Login: billewanick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried running the update script and everything works except for the uiYarnDepsSha256
```
{
  "version": "0.13.3",
  "serverSha256": "sha256-Ht+gcNv8gQAQtEuAJ/QH4nNvo+PZogNB09f4eRlvIYg=",
  "serverCargoSha256": "sha256-j/l/muCQefvuuWsi+Iahr1M4V6AUzmxm3pr7cJxw7Ww=",
  "uiSha256": "sha256-uHb+V3zadiHlExpmAdRLoV3F/0mrYrko6RTDJcw9YO4=",
  "uiYarnDepsSha256": "error: fetchYarnDeps requires a hash"
}
```
