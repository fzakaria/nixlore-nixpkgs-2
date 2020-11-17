From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium client ID policy change
Date: Tue, 17 Nov 2020 17:14:15 +0000
Message-ID: <104067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104067
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this email from Google:

> Hi,
>
> We are writing to let you know that Google will discontinue support for sign-ins to Google accounts from embedded browser frameworks, starting January 4, 2021.
>
> We are following up with you about a recent blog post outlining our effort to block less secure browsers and applications. Most of the traffic we have detected from your client ID in the last 30 days would not be affected by this change.
>
> Nevertheless, we recommend that you take the time to review your use of Google Account authorization flows in the following Google OAuth client IDs and confirm that you are in compliance with the policy before January 4, 2021:
> 
>     Chromium on NixOS
> 
> Please refer to our blog post for more information about the policy enforcement and how to test your apps for potential impact. If necessary, you may request a Policy enforcement extension request for embedded browser frameworks, expiring June 30, 2021, by providing all required information.
> 
> Sincerely,
> 
> The Google Account Security Team

This refers to the `google_default_client_id` (404761575300.apps.googleusercontent.com) in pkgs/applications/networking/browsers/chromium/common.nix.

No idea what the impact of this policy change is on Chromium in NixOS.

@primeos @thefloweringash @bendlas

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104067
