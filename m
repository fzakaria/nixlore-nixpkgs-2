From: "jdheyburn" <jdheyburn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] healthchecks: Create superuser idempotently
Date: Wed, 31 Aug 2022 06:10:14 +0000
Message-ID: <188843.c1232504387@nixpkgs.nixlore.dev>
In-Reply-To: <188843@nixpkgs.nixlore.dev>
References: <188843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188843#issuecomment-1232504387
X-GitHub-Login: jdheyburn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phaer Thanks - this is my first Django app I've deployed on NixOS so I'm unsure what the convention is.

The motivation for this change was a means of logging in to the service without having to perform any manual tasks. I had started with making EMAIL_HOST_PASSWORD secure and then having REGISTRATION_OPEN enabled, so then have a sign-up email sent to myself. That user wouldn't be a superuser however, so I started looking into how we can get a superuser created on start. I'm not sure of how other Django apps solve this problem.
