From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google set to limit Chromium usage of Google APIs
Date: Fri, 22 Jan 2021 04:01:14 +0000
Message-ID: <110245.c765105408@nixpkgs.nixlore.dev>
In-Reply-To: <110245@nixpkgs.nixlore.dev>
References: <110245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110245#issuecomment-765105408
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we should be able to pass these API keys from the environment instead of baking them in. From https://www.chromium.org/developers/how-tos/api-keys

> Providing Keys at Runtime
> 
> If you prefer, you can build a Chromium binary (or use a pre-built Chromium binary) without API keys baked in, and instead  provide them at runtime. To do so, set the environment variables GOOGLE_API_KEY, GOOGLE_DEFAULT_CLIENT_ID and GOOGLE_DEFAULT_CLIENT_SECRET to your "API key", "Client ID" and "Client secret" values respectively.

(This of course doesn't change anything about our API keys becoming unusable after March 15, 2021)
