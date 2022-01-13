From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] peertube: 3.4.1 -> 4.1.0
Date: Thu, 13 Jan 2022 22:31:29 +0000
Message-ID: <154109.c1012577763@nixpkgs.nixlore.dev>
In-Reply-To: <154109@nixpkgs.nixlore.dev>
References: <154109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154109#issuecomment-1012577763
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now peertube manually downloads `youtube-dl` from `https://yt-dl.org/downloads/latest/youtube-dl` to folder  `/var/lib/peertube/storage/bin` and starts it with the command:
```
python /var/lib/peertube/storage/bin/youtube-dl --dump-json -f bestvideo...
```
