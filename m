From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: 5.18.5 -> 5.19.5
Date: Sat, 31 Oct 2020 15:49:19 +0000
Message-ID: <97391.c719951655@nixpkgs.nixlore.dev>
In-Reply-To: <97391@nixpkgs.nixlore.dev>
References: <97391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97391#issuecomment-719951655
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, although I'm having trouble with the `fetch-kde-qt.sh` script:
```
❯ ./maintainers/scripts/fetch-kde-qt.sh pkgs/desktops/plasma-5
--2020-10-31 15:45:14--  https://download.kde.org/stable/plasma/5.20.2/
Resolving download.kde.org (download.kde.org)... 168.119.32.158, 2a01:4f8:242:1ed5::3
Connecting to download.kde.org (download.kde.org)|168.119.32.158|:443... connected.
HTTP request sent, awaiting response... 200 OK
Length: unspecified [text/html]
Saving to: ‘stable/plasma/5.20.2/index.html.tmp’

stable/plasma/5.20.2/index.html.tmp                [ <=>                                                                                               ]  38.89K  --.-KB/s    in 0.08s   

2020-10-31 15:45:15 (469 KB/s) - ‘stable/plasma/5.20.2/index.html.tmp’ saved [39825]

Loading robots.txt; please ignore errors.
--2020-10-31 15:45:15--  https://download.kde.org/robots.txt
Reusing existing connection to download.kde.org:443.
HTTP request sent, awaiting response... 404 Not Found
2020-10-31 15:45:15 ERROR 404: Not Found.

Removing stable/plasma/5.20.2/index.html.tmp since it should be rejected.

--2020-10-31 15:45:15--  https://download.kde.org/stable/plasma/5.20.2/?C=N;O=D
Reusing existing connection to download.kde.org:443.
HTTP request sent, awaiting response... 200 OK
Length: unspecified [text/html]
Saving to: ‘stable/plasma/5.20.2/index.html?C=N;O=D.tmp’

stable/plasma/5.20.2/index.html?C=N;O=D.tmp        [ <=>                                                                                               ]  38.89K  --.-KB/s    in 0.02s   

2020-10-31 15:45:15 (1.81 MB/s) - ‘stable/plasma/5.20.2/index.html?C=N;O=D.tmp’ saved [39825]

Removing stable/plasma/5.20.2/index.html?C=N;O=D.tmp since it should be rejected.

--2020-10-31 15:45:15--  https://download.kde.org/stable/plasma/5.20.2/?C=M;O=A
Reusing existing connection to download.kde.org:443.
HTTP request sent, awaiting response... 200 OK
Length: unspecified [text/html]
Saving to: ‘stable/plasma/5.20.2/index.html?C=M;O=A.tmp’

stable/plasma/5.20.2/index.html?C=M;O=A.tmp        [ <=>                                                                                               ]  38.89K  --.-KB/s    in 0.02s   

2020-10-31 15:45:15 (2.07 MB/s) - ‘stable/plasma/5.20.2/index.html?C=M;O=A.tmp’ saved [39825]

Removing stable/plasma/5.20.2/index.html?C=M;O=A.tmp since it should be rejected.

--2020-10-31 15:45:15--  https://download.kde.org/stable/plasma/5.20.2/?C=S;O=A
Reusing existing connection to download.kde.org:443.
HTTP request sent, awaiting response... 200 OK
Length: unspecified [text/html]
Saving to: ‘stable/plasma/5.20.2/index.html?C=S;O=A.tmp’

stable/plasma/5.20.2/index.html?C=S;O=A.tmp        [ <=>                                                                                               ]  38.89K  --.-KB/s    in 0.02s   

2020-10-31 15:45:15 (1.96 MB/s) - ‘stable/plasma/5.20.2/index.html?C=S;O=A.tmp’ saved [39825]

Removing stable/plasma/5.20.2/index.html?C=S;O=A.tmp since it should be rejected.

--2020-10-31 15:45:15--  https://download.kde.org/stable/plasma/5.20.2/?C=D;O=A
Reusing existing connection to download.kde.org:443.
HTTP request sent, awaiting response... 200 OK
Length: unspecified [text/html]
Saving to: ‘stable/plasma/5.20.2/index.html?C=D;O=A.tmp’

stable/plasma/5.20.2/index.html?C=D;O=A.tmp        [ <=>                                                                                               ]  38.89K  --.-KB/s    in 0.004s  

2020-10-31 15:45:15 (9.98 MB/s) - ‘stable/plasma/5.20.2/index.html?C=D;O=A.tmp’ saved [39825]

Removing stable/plasma/5.20.2/index.html?C=D;O=A.tmp since it should be rejected.

--2020-10-31 15:45:15--  https://download.kde.org/stable/plasma/5.20.2/?C=N;O=A
Reusing existing connection to download.kde.org:443.
HTTP request sent, awaiting response... 200 OK
Length: unspecified [text/html]
Saving to: ‘stable/plasma/5.20.2/index.html?C=N;O=A.tmp’

stable/plasma/5.20.2/index.html?C=N;O=A.tmp        [ <=>                                                                                               ]  38.89K  --.-KB/s    in 0.06s   

2020-10-31 15:45:15 (693 KB/s) - ‘stable/plasma/5.20.2/index.html?C=N;O=A.tmp’ saved [39825]

Removing stable/plasma/5.20.2/index.html?C=N;O=A.tmp since it should be rejected.

--2020-10-31 15:45:15--  https://download.kde.org/stable/plasma/5.20.2/?C=M;O=D
Reusing existing connection to download.kde.org:443.
HTTP request sent, awaiting response... 200 OK
Length: unspecified [text/html]
Saving to: ‘stable/plasma/5.20.2/index.html?C=M;O=D.tmp’

stable/plasma/5.20.2/index.html?C=M;O=D.tmp        [ <=>                                                                                               ]  38.89K  --.-KB/s    in 0.02s   

2020-10-31 15:45:15 (1.69 MB/s) - ‘stable/plasma/5.20.2/index.html?C=M;O=D.tmp’ saved [39825]

Removing stable/plasma/5.20.2/index.html?C=M;O=D.tmp since it should be rejected.

--2020-10-31 15:45:15--  https://download.kde.org/stable/plasma/5.20.2/?C=S;O=D
Reusing existing connection to download.kde.org:443.
HTTP request sent, awaiting response... 200 OK
Length: unspecified [text/html]
Saving to: ‘stable/plasma/5.20.2/index.html?C=S;O=D.tmp’

stable/plasma/5.20.2/index.html?C=S;O=D.tmp        [ <=>                                                                                               ]  38.89K  --.-KB/s    in 0.02s   

2020-10-31 15:45:15 (2.14 MB/s) - ‘stable/plasma/5.20.2/index.html?C=S;O=D.tmp’ saved [39825]

Removing stable/plasma/5.20.2/index.html?C=S;O=D.tmp since it should be rejected.

--2020-10-31 15:45:15--  https://download.kde.org/stable/plasma/5.20.2/?C=D;O=D
Reusing existing connection to download.kde.org:443.
HTTP request sent, awaiting response... 200 OK
Length: unspecified [text/html]
Saving to: ‘stable/plasma/5.20.2/index.html?C=D;O=D.tmp’

stable/plasma/5.20.2/index.html?C=D;O=D.tmp        [ <=>                                                                                               ]  38.89K  --.-KB/s    in 0.02s   

2020-10-31 15:45:15 (2.34 MB/s) - ‘stable/plasma/5.20.2/index.html?C=D;O=D.tmp’ saved [39825]

Removing stable/plasma/5.20.2/index.html?C=D;O=D.tmp since it should be rejected.

FINISHED --2020-10-31 15:45:15--
Total wall clock time: 1.1s
Downloaded: 9 files, 350K in 0.3s (1.32 MB/s)
```
