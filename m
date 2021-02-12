From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.csvw: 1.10.0 -> 1.10.1
Date: Fri, 12 Feb 2021 01:25:01 +0000
Message-ID: <112709.c777906498@nixpkgs.nixlore.dev>
In-Reply-To: <112709@nixpkgs.nixlore.dev>
References: <112709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112709#issuecomment-777906498
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce any problem with `tts`.

```
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.8.7, pytest-6.1.2, py-1.9.0, pluggy-0.13.1
rootdir: /build/source
collected 57 items / 7 deselected / 50 selected

tests/test_audio.py ...                                                  [  6%]
tests/test_demo_server.py ..                                             [ 10%]
tests/test_encoder.py ...                                                [ 16%]
tests/test_glow_tts.py .                                                 [ 18%]
tests/test_layers.py ......                                              [ 30%]
tests/test_loader.py ...                                                 [ 36%]
tests/test_preprocessors.py .                                            [ 38%]
tests/test_speedy_speech_layers.py ....                                  [ 46%]
tests/test_tacotron2_model.py ....                                       [ 54%]
tests/test_tacotron_model.py ....                                        [ 62%]
tests/test_text_cleaners.py ...                                          [ 68%]
tests/test_vocoder_melgan_discriminator.py ..                            [ 72%]
tests/test_vocoder_melgan_generator.py .                                 [ 74%]
tests/test_vocoder_parallel_wavegan_discriminator.py ..                  [ 78%]
tests/test_vocoder_parallel_wavegan_generator.py .                       [ 80%]
tests/test_vocoder_pqmf.py .                                             [ 82%]
tests/test_vocoder_rwd.py .                                              [ 84%]
tests/test_vocoder_wavernn.py .                                          [ 86%]
tests/test_vocoder_wavernn_datasets.py .                                 [ 88%]
tests/test_wavegrad_layers.py .....                                      [ 98%]
tests/test_wavegrad_train.py .                                           [100%]

================= 50 passed, 7 deselected in 290.39s (0:04:50) =================
Finished executing pytestCheckPhase
pytestcachePhase
/nix/store/y36f1ckz20hg3qmx954jd6rf61pf9sm9-tts-0.0.9
```
