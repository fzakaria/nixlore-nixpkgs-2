From: "alberand" <alberand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TandoorRecipes: failing to save images (to sql database)
Date: Mon, 23 Sep 2024 11:11:29 +0000
Message-ID: <200219.c2367904315@nixpkgs.nixlore.dev>
In-Reply-To: <200219@nixpkgs.nixlore.dev>
References: <200219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200219#issuecomment-2367904315
X-GitHub-Login: alberand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't work for me too. Haven't tried to obtain debug log yet. But I see that Django is looking for some images which aren't there. So, I suppose they are in DB but not saved to disk.
```
Sep 23 13:02:41 nixxy gunicorn[18623]: WARNING:django.request:Not Found: /media/recipes/9c8a7033-b86e-4e27-96fb-78626a80bd79_1.jpg
Sep 23 13:02:45 nixxy gunicorn[18623]: WARNING:django.request:Not Found: /media/recipes/9c8a7033-b86e-4e27-96fb-78626a80bd79_1.jpg
Sep 23 13:02:50 nixxy gunicorn[18623]: WARNING:django.request:Not Found: /media/recipes/63ca95d7-0199-41c9-b515-3462acf814d1_1.jpg
```
