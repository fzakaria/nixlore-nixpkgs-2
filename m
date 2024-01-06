From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Sat, 06 Jan 2024 04:31:10 +0000
Message-ID: <209192.c1879545002@nixpkgs.nixlore.dev>
In-Reply-To: <209192@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#issuecomment-1879545002
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Guys, I added "cockpit" in the list of packages on nix, then did a switch however when I go to X.X.X.X:9090 i get Unable to connect
> 
> ![image](https://private-user-images.githubusercontent.com/5040419/294647225-e7752586-234c-4f23-9253-610c4b2253f7.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MDQ1MTU2OTYsIm5iZiI6MTcwNDUxNTM5NiwicGF0aCI6Ii81MDQwNDE5LzI5NDY0NzIyNS1lNzc1MjU4Ni0yMzRjLTRmMjMtOTI1My02MTBjNGIyMjUzZjcucG5nP1gtQW16LUFsZ29yaXRobT1BV1M0LUhNQUMtU0hBMjU2JlgtQW16LUNyZWRlbnRpYWw9QUtJQVZDT0RZTFNBNTNQUUs0WkElMkYyMDI0MDEwNiUyRnVzLWVhc3QtMSUyRnMzJTJGYXdzNF9yZXF1ZXN0JlgtQW16LURhdGU9MjAyNDAxMDZUMDQyOTU2WiZYLUFtei1FeHBpcmVzPTMwMCZYLUFtei1TaWduYXR1cmU9Mzk0NDUxZDA3YTZjZjk4MzU5MTNiZWYzZDZiZTNhODJiNWM1ODg5ODEwMzAyYWQ5ZGMzOTlmMWIyNDVkZjc3ZSZYLUFtei1TaWduZWRIZWFkZXJzPWhvc3QmYWN0b3JfaWQ9MCZrZXlfaWQ9MCZyZXBvX2lkPTAifQ.7OGhM2854IBE5n0dpxg0YnNfo27jGXU_PU3cyaFAx5o)

You have to use the module. `environment.systemPackages` doesn't work.
