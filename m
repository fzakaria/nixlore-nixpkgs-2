From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox: 79.0 -> 80.0, firefox-esr-78: 78.1.0esr -> 78.2.0esr, firefox-esr-68: 68.11.0esr -> 68.12.0esr
Date: Fri, 28 Aug 2020 18:19:39 +0000
Message-ID: <96454.c683032845@nixpkgs.nixlore.dev>
In-Reply-To: <96454@nixpkgs.nixlore.dev>
References: <96454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96454#issuecomment-683032845
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I just noticed those errors, but it can be that they are from my config, which is kinda broken. This errors occur when right clicking an tab, trying to open it in another container (with the mozzilla container addon)

~~~
console.warn: LoginRecipes: "getRecipes: falling back to a synchronous message for:" "https://github.com"
JavaScript error: resource://gre/modules/TelemetrySession.jsm, line 1166: Error: TelemetryStopwatch: finishing nonexisting stopwatch. Histogram: "FOG_EVAL_WINDOW_RAISED_S", key: ""
Gdk-Message: 20:16:16.192: Unable to load hand2 from the cursor theme
JavaScript error: resource://gre/modules/ExtensionChild.jsm, line 813: DataCloneError: The object could not be cloned.
JavaScript error: , line 0: AbortError: The operation was aborted.
Gdk-Message: 20:17:01.923: Unable to load hand2 from the cursor theme
Gdk-Message: 20:17:03.838: Unable to load hand2 from the cursor theme
Gdk-Message: 20:17:22.635: Unable to load hand2 from the cursor theme
Gdk-Message: 20:17:23.412: Unable to load split_h from the cursor theme
Gdk-Message: 20:17:23.412: Unable to load sb_h_double_arrow from the cursor theme
Gdk-Message: 20:17:23.429: Unable to load hand2 from the cursor theme
Gdk-Message: 20:17:23.495: Unable to load hand2 from the cursor theme
JavaScript error: resource://gre/modules/ExtensionChild.jsm, line 813: DataCloneError: The object could not be cloned.
JavaScript error: , line 0: AbortError: The operation was aborted.
~~~
