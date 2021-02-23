From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst-plugins-good: Add optional qt5Support
Date: Tue, 23 Feb 2021 09:31:07 +0000
Message-ID: <110608.r596139017@nixpkgs.nixlore.dev>
In-Reply-To: <110608@nixpkgs.nixlore.dev>
References: <110608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110608#pullrequestreview-596139017
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

So, enabling `qt5Support` gives a 780M increase to the closure size, so it's definitely better to keep it disabled by default. I also tested that gst-plugins-good and nheko build.

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
