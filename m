From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fancontrol: restart service after suspend
Date: Thu, 12 Jan 2023 19:51:44 +0000
Message-ID: <210417.c1380926590@nixpkgs.nixlore.dev>
In-Reply-To: <210417@nixpkgs.nixlore.dev>
References: <210417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210417#issuecomment-1380926590
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@evils , could you please review this PR?

As maintainer (and also #144210), let me know if the implementation is OK for you. If the restart of the service might be a problem, we might put it behind a separate option (e.g. `options.hardware.fancontrol.restart-after-suspend`).
