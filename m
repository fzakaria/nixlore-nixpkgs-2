From: "cleeyv" <cleeyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update of all Jitsi Meet components
Date: Thu, 03 Nov 2022 21:10:34 +0000
Message-ID: <198303.c1302666655@nixpkgs.nixlore.dev>
In-Reply-To: <198303@nixpkgs.nixlore.dev>
References: <198303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198303#issuecomment-1302666655
X-GitHub-Login: cleeyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw the same test failure that you posted, and after some debugging realized that you had encountered the same problem in the jitsi-meet test earlier this year and fixed it by removing the log grep for an obsolete videobridge health check. I have made the same fix here and the test now completes successfully.
